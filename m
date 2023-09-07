From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Thu, 07 Sep 2023 10:49:44 +0000
Message-ID: <253561.rc1318430460@nixpkgs.nixlore.dev>
In-Reply-To: <253561.patch.d8baf4220740@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev> <253561.patch.d8baf4220740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#discussion_r1318430460
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    webkitgtk # webkit2gtk-4.0
> +    pcre # libpcre2.pc
> +  ];
> +
> +  meta = with lib; {
> +    description = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";
> +    homepage = "https://github.com/juce-framework/JUCE";
> +    license = with licenses; [ isc gpl3 ];

`gpl3` is deprecated, it should be either `gpl3Only` or `gpl3Plus`. I couldn't find out which one JUCE is using though, so you should consider opening an issue to them asking them which one they're using
