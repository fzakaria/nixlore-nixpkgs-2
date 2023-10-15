From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 07:41:35 +0000
Message-ID: <241717.rc1359803899@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359749582@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359749582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359803899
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

Unfortunately manual yes. There are short comments describing their situations, they all have sandbox-related issues AFAICT. It's likely that one change would fix an entire block of tests at the same time (or at least enough to re-evaluate them), so grouping them made sense to me:

All tests in block 1 have a dependency on the `ShapeMaterial` class, which [requires a functional OpenGL context to be available](https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/blob/976aeb5f40291044dcebb6d221821ef27bd44a78/src/LomiriToolkit/uclomirishape.cpp#L215-217) & accessible, presumably for something rendering-related (I don't remember the details, been too long). The required context is not available in the fully sandboxed build environment and `ShapeMaterial` doesn't check if requesting it failed, so later on it will segfault when it tries to use it. This exact failure affects all of these tests.

All tests in block 2 attempt to observe some signal-emitting state change in the QML shader compiler via [QSignalSpies](https://doc.qt.io/qt-5/qsignalspy.html). It seems like these signal spies do not work in the build sandbox, I've also noticed this in tests of other Lomiri packages. I don't know the exact cause of this, haven't debugged it further.
