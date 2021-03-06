From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add an option to disable imagick in NextCloud
Date: Sat, 06 Mar 2021 18:52:01 +0000
Message-ID: <115279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115279
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is [some discussion](https://github.com/nextcloud/server/issues/13099) about the use of imagemagick in NextCloud due to [past CVEs](https://www.cvedetails.com/vulnerability-list.php?vendor_id=1749&cvssscoremin=9). Admins may want to disable it unless they are certain that users won't upload untrusted files (which can easily happen by accident if folder sync is active).

NextCloud is only passing certain file types to imagemagick but it is doing so based on the file extension. Therefore, an attacker can pass any file type to imagemagick. I have tested this with a PNM image (not supported by NextCloud) that I have renamed to `tux.heif`. `tux.pnm` doesn't get a preview image but `tux.heif` does, i.e. NextCloud thinks it is HEIF and passes it to ImageMagick, which processes it as PNM.

There are several ways to disable imagick:
1. Disable `enable_previews` in the NextCloud config. This will not only disable imagick but also previews for PNG and JPEG (which do not use imagick).
2. Set `enabledPreviewProviders`in the NextCloud config. This may need manual adjustment after a NextCloud update.
3. Disable the `imagick` extension for PHP. This also disables it for NextCloud plugins.

Option 1 and 2 can already be used by an admin if the drawbacks are acceptable. However, I think 3 is the best option in most cases. [This commit](https://github.com/NixOS/nixpkgs/commit/0ff63a3fa6f5a3da5bc7d85f6fe0cc5f87df94b3) has added options that disable the other PHP extensions that used to be added by default. I think we should do the same for imagick.

If imagick is disabled, NextCloud will automatically disable the preview generators that need it. It will also show a warning about that (which is subject to debate in the issue linked above) and there may be some implications for the themes app (which I don't use). Therefore, I think we should keep imagick enabled by default and leave the decision to the admin.

We could also add a suitable policy for ImageMagick and thereby disable any file formats or features that are considered insecure. I don't think I could write such a policy and be sure that it is secure (or even "secure enough"). In addition, we will have to keep it up-to-date with newer versions and CVEs. That is why I recommend that we only add a simple off switch.

The above information is based on NextCloud 20. I will wait until [this commit](https://github.com/NixOS/nixpkgs/pull/115089) and NextCloud 21 have landed in nixos-unstable (and on my server) and then test again and create a PR if there is any interest in having this upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115279
