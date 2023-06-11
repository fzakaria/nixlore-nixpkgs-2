From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 11 Jun 2023 13:28:44 +0000
Message-ID: <222536.c1586167616@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1586167616
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I do in this case is just sort the keys based on a custom order which has bss at the top among other things before emitting them to the file.

Thanks for your suggestion. Unfortunately I personally think that there is no feasible path forward to a settings-style configuration for hostapd.

The main issue being this [gigantic list of options](https://w1.fi/cgit/hostap/tree/hostapd/config_file.c?id=4120f9d7ab12660364ca4c9dd6e6e4cb66f5342a#n2310) which we would have to manually sift through to determine whether an option is global or BSS-specific and whether it is repeatable. And we'd have to repeat that on every hostapd release. So I believe the small benefits don't justify the immense maintaining cost here (at least I wouldn't want to do that each release). Since hostapd's format is proprietary it's not really possible to design something that doesn't suddenly break when hostapd introduces a new obscure option. Missing a sorting rule or repeated option would be way worse for users than resorting to `extraConfig`, especially since users can write their own config adapter if they want.

This PR already exposes first-class options for everything needed by the average user. a future PR might extend this module to add more support for WiFi 6 related configuration. So `extraConfig` usage should already be rare (or simple) and thus I think having `extraConfig` is currently preferrable.

The proper way to solve this would be to push hostapd to use a proper standardized configuration format. Not sure if that will ever happen though.

**EDIT:** I'm of course not opposed to RFC42 in any way, so if you happen to have a better solution I'm all-ears :D
