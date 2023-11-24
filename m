From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Fri, 24 Nov 2023 15:34:38 +0000
Message-ID: <241717.rc1404473200@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359749582@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359749582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1404473200
X-GitHub-Login: wineee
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

@OPNA2608  In [tests/checkresults.sh](https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/blob/main/tests/checkresults.sh), you can add these files to `EXCEPTIONS_FILES` list,  when these tests fail count it as `EXCEPTIONS_FAILURES_FILES` instead of `FAILURES_FILES`. Similarly, upstream [allows some warnings](https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/blob/main/tests/checkresults.sh?ref_type=heads#L59-L66
) to continue to exist

A small patch should be better than deleting the file here, In this way, these tests will still get executed, and if they are fixed in the future, you can also know from build log
