From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Fri, 26 Feb 2021 09:14:34 +0000
Message-ID: <101071.rc583492076@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583492076
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -662,6 +662,24 @@ self: super:
> [...]
> +     so that module maintainers can now more easily write AppArmor profiles for NixOS.
> +     The most notable change on the user-side is the new option <xref linkend="opt-security.apparmor.policies"/>,
> +     replacing the previous <literal>profiles</literal> option
> +     to provide a way to disable a profile
> +     and to select whether to confine in enforce mode (default)
> +     or in complain mode (see <literal>journalctl -b --grep apparmor</literal>).
> +     Before enabling this module, either directly
> +     or by importing <literal>&lt;nixpkgs/nixos/modules/profiles/hardened.nix&gt;</literal>,

Thank you for continuing this work. However, I think I didn't realize this last year — it's not merely people knowingly enabling AppArmor for the first time but all users of the hardened profile¹ who, upon updating (perhaps automatically) to a version of nixpkgs that includes these changes, will get any already-running confinable processes killed? What's the risk of data loss, especially with `system.autoUpgrade`?

<small>¹ unless they've specifically disabled AppArmor for some reason</small>
