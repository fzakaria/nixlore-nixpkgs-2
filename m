From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 07:53:00 +0000
Message-ID: <241717.rc1359805837@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359750051@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359750051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359805837
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +    for pcFile in Lomiri{Gestures,Metrics,Toolkit}.pc; do
> +      substituteInPlace $out/lib/pkgconfig/$pcFile \
> +        --replace "${lib.getLib qtbase}/lib" "\''${prefix}/lib" \
> +        --replace "${lib.getDev qtbase}/include" "\''${prefix}/include"
> +    done
> +
> +    # These are all dev-related tools, but declaring a bin output also moves around the QML modules
> +    moveToOutput "bin" "$dev"

Binaries are all testing/development-related and thus wholly irrelevant for the main point of this package: providing QML modules.

```
↪ ls /nix/store/6kcay75xfvx4j3xm04mswhyavdml14ax-lomiri-ui-toolkit-1.3.5010-dev/bin/
apicheck  lomiri-app-launch-profiler-lttng  lomiri-app-launch-tracepoints  lomiri-appstart-profile  lomiri-appstart-test  lomiri-ui-toolkit-launcher
```

No reverse dependencies are pulling in LUITK for these binaries, so moving them out of `out` to reduce runtime closure size made sense to me. `bin` is problematic because QML modules seem to be expected there, if it exists. `dev` appeared to be the best place for these.
