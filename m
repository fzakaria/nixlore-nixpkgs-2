From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Fri, 24 Nov 2023 15:55:47 +0000
Message-ID: <241717.rc1404490039@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1404394740@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1404394740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1404490039
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,344 @@
> [...]
> +    qtsystems
> +  ];
> +
> +  propagatedBuildInputs = [
> +    qtfeedback
> +    qtgraphicaleffects
> +    qtsvg
> +    qtwayland

- feedback & graphicaleffects should show up when you grep the installed qml files for import statements. they're propagated so individual applications don't need to figure out via trial-and-error which modules they depend upon also happen to require feedback / graphicaleffects
- svg... i don't remember, been too long :slightly_frowning_face:. i think for svg icon format support? Can try to check.
- wayland so all applications using the toolkit work on wayland, outside of Lomiri
