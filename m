From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 03:39:26 +0000
Message-ID: <241717.rc1359749582@nixpkgs.nixlore.dev>
In-Reply-To: <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359749582
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +      "tst_toggles.13.qml"
> +
> +      # SignalSpy on QML shader compilers are failing for unknown reasons
> +      "tst_icon.11.qml"
> +      "tst_icon.13.qml"
> +    ]}; do
> +      find tests/unit -name $badQmlTest -delete
> +    done

how did you detect them? I'm guessing this was a manual effort? I can see a problem where when the package gets update some tests stay excluded even when they got fixed which would be meh. Also usually we write a comment why a particular test isn't working but I can see why you didn't do it in this case and at least for me that's not a blocker.
