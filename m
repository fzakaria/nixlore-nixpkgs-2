From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.chromium.extensions` should apply to `pkgs.ungoogled-chromium`
Date: Sat, 14 Oct 2023 22:20:53 +0000
Message-ID: <158449.c1763195976@nixpkgs.nixlore.dev>
In-Reply-To: <158449@nixpkgs.nixlore.dev>
References: <158449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158449#issuecomment-1763195976
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening while investigating a bit to see whether it's possible to add this functionality after all.

Extensions can be installed in Chrome/Chromium by [setting `ExtensionInstallForcelist` in the application profile](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/programs/chromium.nix). This property [supports](https://chromeenterprise.google/policies/?policy=ExtensionInstallForcelist) installing from ~arbitrary URLs, so maybe it can be forced to install from the web store by specifying the URL to the "Update Manifest XML document" on the Chrome web store~ `file://` URLs. [I can't tell whether `ExtensionInstallForcelist` is supported in Ungoogled Chromium](https://github.com/ungoogled-software/ungoogled-chromium/issues/2523), but it seems downloading the CRX file at build time and installing it this way would be an easy solution.

If this is not supported at all, it is possible to "load unpacked" extensions in [developer mode](chrome://extensions/). Maybe downloading (and extracting?) the extensions separately will allow us to support this? Seems clunky.

[Can I install extensions or themes from the Chrome Webstore?](https://ungoogled-software.github.io/ungoogled-chromium-wiki/faq#can-i-install-extensions-or-themes-from-the-chrome-webstore) mentions creating an "External Extension Descriptor (Linux systems only)" which can be used to load an extension when starting the browser. As far as I can tell, *if* the user is installing ungoogled-chromium for Linux:

1. Download the CRX files for each extension. This would require some parsing of `ExtensionInstallForcelist` entries, since the user might have specified the CRX URL themselves.
2. Get the extension version. This *might usually* be part of the URL, but that's not guaranteed, so we'd probably have to [parse the CRX file](https://chromium.googlesource.com/chromium/src/+/lkgr/components/crx_file/README.md) to get it reliably.
3. Put the path of the CRX file and the extension version in a JSON file as described.

Another alternative is installing the [chromium-web-store](https://github.com/NeverDecaf/chromium-web-store) extension.
