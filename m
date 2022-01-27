From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Thu, 27 Jan 2022 20:06:29 +0000
Message-ID: <156858.r865373078@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#pullrequestreview-865373078
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> No biggie, I think we're fine with enabling polkit in programs.sway for now then.

Only for Sway. As I stated this doesn't just affect Sway. It affects at least any wlroots based Wayland compositor (you can e.g. test it with `nixosTests.tinywl` as well). There's also a good chance that this'll affect `startx` as well.
**Edit:** I see you even had to enable it for LightDM so other login managers are likely affected as well (I assumed they'd be fine as they used to run with elevated privileges (IIRC) but I'm not sure how the situation currently looks).

But as I noted earlier:
> We might be able to avoid these issues by building systemd without polkit support:

I quickly tested this via the VM test for Sway and the following patch does indeed fix it (without `security.polkit.enable = true`):
```
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 3c11c03dfdc..f201ca149e2 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -88,7 +88,7 @@
 , withNss ? !stdenv.hostPlatform.isMusl
 , withOomd ? false
 , withPCRE2 ? true
-, withPolkit ? true
+, withPolkit ? false
 , withPortabled ? false
 , withRemote ? !stdenv.hostPlatform.isMusl
 , withResolved ? true
```

This is unfortunate for the `security.polkit.enable = true;` case but I guess we should apply it for now if there's no alternative.
**Edit:** The best solution might be to build both variants on Hydra and set the default for `systemd.package` based on `security.polkit.enable`.
