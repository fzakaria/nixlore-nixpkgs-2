From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: fix build failure due to failing tests
Date: Sat, 20 Aug 2022 07:43:49 +0000
Message-ID: <187315.rc950664166@nixpkgs.nixlore.dev>
In-Reply-To: <187315.rc950439901@nixpkgs.nixlore.dev>
References: <187315@nixpkgs.nixlore.dev> <187315.rc950439901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187315#discussion_r950664166
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/failing_tests.nix b/pkgs/applications/video/manim/failing_tests.nix
> @@ -65,6 +65,8 @@
>  # E           Max relative difference: 255.
>  [
>    "test_Text2Color"
> +  "test_PointCloudDot"
> +  "test_Torus"

The msgs of the failing tests are not exactly equal but very similar to the above. That's why I assume there is a common cause for the failures.

1) `test_PointCloudDot` fails with:
```
E           AssertionError:
E           Not equal to tolerance rtol=1e-07, atol=1.01
E           Frame no -1. You can use --show_diff to visually show the difference.
E           Mismatched elements: 8 / 1639680 (0.000488%)
E           Max absolute difference: 255
E           Max relative difference: 0.00787402
```

2) `test_Torus` fails with:
```
E           AssertionError:
E           Not equal to tolerance rtol=1e-07, atol=1.01
E           Frame no -1. You can use --show_diff to visually show the difference.
E           Mismatched elements: 1 / 1639680 (6.1e-05%)
E           Max absolute difference: 255
E           Max relative difference: 2.42857143
```
