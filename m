From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Sat, 25 Mar 2023 15:47:16 +0000
Message-ID: <161369.c1483854812@nixpkgs.nixlore.dev>
In-Reply-To: <161369@nixpkgs.nixlore.dev>
References: <161369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161369#issuecomment-1483854812
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have finally found the relevant URL that VSCode use to download extension VSIX files from the Marketplace:

### The relevant `downloadUrl`

From https://github.com/microsoft/vscode/blob/1.76.2/src/vs/workbench/contrib/extensions/browser/extensionsActions.ts#L166-L197

When trying to download the extension `redhat.java` (publisher: `redhat`, extension name: `java`) version `1.17.2023032504`, the download URL will be

```
https://marketplace.visualstudio.com/_apis/public/gallery/publishers/redhat/vsextensions/java/1.17.2023032504/vspackage
```

when `targetPlatform` is `universal`,

or

```
https://marketplace.visualstudio.com/_apis/public/gallery/publishers/redhat/vsextensions/java/1.17.2023032504/vspackage?targetPlatform=linux-x64
```

when `targetPlatform` is `linux-x64`.

Here, the `serviceUrl` for the official Visual Studio Marketplace is `https://marketplace.visualstudio.com/_apis/public/gallery`.

### Comparison to the legacy download URL

The legacy download URL in the current implementation used in the current `vscode.extensions` in Nixpkgs and the current `nix-prefetch-vscode-marketplace` here is

```
https://redhat.gallery.vsassets.io/_apis/public/gallery/publisher/redhat/extension/java/1.17.2023032504/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
```

The key difference is that, the legacy download URL doesn't support `targetPlatform` other than `universal`, but it supports specifying the version as `latest` instead of the exact version. For the new download URL, you need to get the exact version first.

### Status of the legacy download URL

Aside from the `targetPratform` issue, there are already packages that is only available through the new download URL. One example is `vscjava.vscode-gradle`. See https://github.com/NixOS/nixpkgs/pull/199157#discussion_r1145507322

### Issues to overcome before adopting the new download URL

So, there are currently two obstacles preventing me from switching to the relevant (new) download URL

*   `curl` always get blocked when trying to download the VSIX file through the new URL.
    
    ```json
    {
      "$id": "1",
      "innerException": null,
      "message": "Request was blocked due to exceeding usage of resource Count in namespace AnonymousId. For more information on why your request was blocked, see the topic \"Rate limits\" on the Microsoft Web site (https://go.microsoft.com/fwlink/?LinkId=823950).",
      "typeName": "Microsoft.TeamFoundation.Framework.Server.RequestBlockedException, Microsoft.TeamFoundation.Framework.Server",
      "typeKey": "RequestBlockedException",
      "errorCode": 0,
      "eventId": 3000
    }
    ```

    Some potential solutions can be found in the answers to the SO question https://stackoverflow.com/questions/2440729/how-can-i-emulate-a-get-request-exactly-like-a-web-browser , one of them is by setting the "User Agent" with the `-A` flag.

*   Need to find a way to fetch the latest version prior to downloading the VSIX file.

    It would also reduce the overhead greatly if we could find the way VSCode get those metadata without downloading the VSIX file.
