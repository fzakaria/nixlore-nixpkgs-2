From: "gbirke" <gbirke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oh-my-fish: omf-install fails
Date: Tue, 21 Nov 2023 18:48:00 +0000
Message-ID: <212158.c1821469903@nixpkgs.nixlore.dev>
In-Reply-To: <212158@nixpkgs.nixlore.dev>
References: <212158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212158#issuecomment-1821469903
X-GitHub-Login: gbirke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through the Oh-my-Fish installer code and found the issue: The installer does not set permissions for the user directory after copying the files. I suggested a change to the project, but since this is an edge case that's very Nix specific, changing the package to patch the original source before running the installer, as @AndersonTorres suggested, might be the better option. 

I don't have the skill set yet to create such a patch for the package, but here are some pointers:

1. Patch the file `$out/share/${finalAttrs.pname}/bin/install` before running it
2. Look for the following lines:
```fish
  # Copy the source into the install location.
  command cp -r "$OFFLINE_PATH" "$OMF_PATH"
    or abort "Failed to copy source!"
```
3. Add the following line(s) after that:
```fish
chmod -R u+w "OMF_PATH"
```
