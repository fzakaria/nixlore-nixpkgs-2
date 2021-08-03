From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] UHK-agent: Support for Ultimate Hacking Keyboard udev-rules and configuration application
Date: Tue, 03 Aug 2021 11:42:15 +0000
Message-ID: <132420.rc681680017@nixpkgs.nixlore.dev>
In-Reply-To: <132420.patch.6d38891b42fe@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev> <132420.patch.6d38891b42fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420#discussion_r681680017
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Agent is the configuration application of the Ultimate Hacking Keyboard.";
> +    homepage = "https://github.com/UltimateHackingKeyboard/agent";
> +    license = licenses.mit;

```suggestion
    license = licenses.unfreeRedistributable;
```

I should have been more clear: the benneti derivation you credit is MIT, [upstream](https://github.com/UltimateHackingKeyboard/agent/blob/master/LICENSE) isn't MIT.
