From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sat, 25 Nov 2023 12:13:53 +0000
Message-ID: <241717.rc1404865458@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359749582@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359749582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1404865458
X-GitHub-Login: OPNA2608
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

I pushed a patch which adjusts `tests/checkresults.sh` for our needs. I'll still open an issue upstream to inquire if they have any ideas about the QOpenGLContext issue, and if this way to disable failing tests would be interesting enough for them to upstream.

Edit: https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/issues/35

Since this now makes it possible to see if the tests ever start working again, I think the original issue of the thread has been resolved.
