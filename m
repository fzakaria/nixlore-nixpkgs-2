From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Fri, 17 Sep 2021 19:13:13 +0000
Message-ID: <136902.rc711292688@nixpkgs.nixlore.dev>
In-Reply-To: <136902.rc711289044@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev> <136902.rc711289044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#discussion_r711292688
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  propagatedBuildInputs = [ keyring ];
> +
> +  checkInputs = [ mock pytestCheckHook ];
> +
> +  # notifysend assumes dbus is not installed, it fails and is not very robust.
> +  # test_uniqueid fails during nix-build, but I am not able to explain why. 
> +  # The test and the API under test do work outside the nix build.
> +  pytestFlagsArray = [ "plyer/tests" ''-k "not test_notification_notifysend and not test_uniqueid"'' ];

oh nice, done
