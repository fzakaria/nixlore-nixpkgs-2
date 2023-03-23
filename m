From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vscjava.vscode-gradle: init at 3.12.2022110200
Date: Thu, 23 Mar 2023 04:57:34 +0000
Message-ID: <199157.rc1145679879@nixpkgs.nixlore.dev>
In-Reply-To: <199157.rc1131125824@nixpkgs.nixlore.dev>
References: <199157@nixpkgs.nixlore.dev> <199157.rc1131125824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199157#discussion_r1145679879
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2703,6 +2703,18 @@ let
>  
>        ms-vsliveshare.vsliveshare = callPackage ./ms-vsliveshare-vsliveshare { };
>  
> +      vscjava.vscode-gradle = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscjava";
> +          publisher = "vscode-gradle";
> +          version = "3.12.2022110200";

The VSCode extension gallery API is left undocumented. The only publicly-available "documentation" is the source code of VSCode OSS.

I guess they have changed the URL used to download the extension file (`.vsix`), and could add the new URL into the `urls` list of the fetcher.

However, I constantly got blocked:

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

and all my attempts to use `curl` and `wget` to download from this url failed. (My knowledge toward cURL and crowlers are still limited. Maybe there's a way to satisfy the site?)
