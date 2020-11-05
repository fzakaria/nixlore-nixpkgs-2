From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 05 Nov 2020 06:10:33 +0000
Message-ID: <102306.rc517812342@nixpkgs.nixlore.dev>
In-Reply-To: <102306.patch.424090232189@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.patch.424090232189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r517812342
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Metal/default.nix b/pkgs/development/python-modules/pyobjc-framework-Metal/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --replace 'v = Metal.MTLSamplePositionMake(0.5, 1.5)' "" \
> +      --replace 'self.assertIsInstance(v, Metal.MTLSamplePosition)' "" \
> +      --replace 'self.assertEqual(v, (0.5, 1.5))' ""
> +
> +    # Remove Test which is probably missing a sdk check
> +    # AttributeError: MTLIndirectCommandBufferExecutionRangeMake
> +    substituteInPlace PyObjCTest/test_mtlindirectcommandbuffer.py \
> +      --replace 'def test_functions(self):' 'def disabled_test_functions(self):'

pytestCheckHook.
