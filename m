From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Thu, 24 Feb 2022 13:40:27 +0000
Message-ID: <161003.c1049871735@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1049871735
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I don't see that problem since I use a password/email login rather than github. How do we implement the `element:` schema? Is this an option in the bundle plist?

It’s another element in the plist. `desktopToDarwinBundle` would need to parse the scheme out of the `MimeType` property and set it up appropriately in the plist. If I (manually) translate `MimeType=x-scheme-handler/element` to the following, login via GitHub works.
```
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Viewer</string>
        <key>CFBundleURLName</key>
        <string>x-scheme-handler/element</string>
        <key>CFBundleURLSchemes</key>
        <array>
                <string>element</string>
        </array>
    </dict>
</array>
```
> Yes, I've seen this issue many times, after I upgrade `alacritty` I have to allow it access to various folders again. I believe we currently set the signature to something like: `???`. Do we know how to calculate the signature? It would be nice for it to be code signed. I think @toonn raised a point that it also could impact launch time of applications. It would be nice to get that fixed.

Are you on x86_64-darwin or aarch64-darwin? At least for iTerm2, it’s _much_ worse on aarch64-darwin. I have to [hack][1] around it in my nixos-configs (which I plan to upstream into nixpkgs someday). Otherwise, I get a prompt every time I type a letter in fish when pwd is e.g., `~/Downloads`. The fix for that issue is using `codesign -i <bundle identifier>` to resign the binaries with the identifier in the bundle. In `desktopToDarwinBundle`, that’s being set to `org.nixos.${name}`, so the binaries would need to be resigned with that.

[1]: https://github.com/reckenrode/nixos-configs/blob/main/overlays/darwin/iterm2/default.nix
