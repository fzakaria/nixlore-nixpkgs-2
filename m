From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Thu, 02 Feb 2023 13:07:29 +0000
Message-ID: <206559.rc1094509619@nixpkgs.nixlore.dev>
In-Reply-To: <206559.rc1094238635@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev> <206559.rc1094238635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#discussion_r1094509619
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/musescore.nix b/nixos/tests/musescore.nix
> @@ -40,51 +39,79 @@ in
> [...]
>      machine.send_key("ret")
>  
> -    machine.screenshot("MuseScore2")
> +    machine.screenshot("MuseScore4")
>  
>      # Wait until PDF is exported
> -    machine.wait_for_file("/root/Documents/MuseScore3/Scores/Untitled.pdf")
> +    # machine.wait_for_file("/root/Documents/MuseScore4/Scores/Untitled score.pdf")

Maybe it can be made to work by adding some escaping, e.g. `machine.wait_for_file("'/root/Documents/MuseScore4/Scores/Untitled score.pdf'")`? Maybe the `wait_for_file` can be fixed for everyone?
