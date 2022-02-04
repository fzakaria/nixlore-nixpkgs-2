From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire 0.3.25 on kernel 5.11.11. No input on external usb interface Presonus 1810c.
Date: Fri, 04 Feb 2022 16:05:18 +0000
Message-ID: <122008.c1030126088@nixpkgs.nixlore.dev>
In-Reply-To: <122008@nixpkgs.nixlore.dev>
References: <122008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122008#issuecomment-1030126088
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a configuration problem, specifically the interface being set to an output-only profile.
If you open pavucontrol and go to the Configuration tab, does it offer you any profiles with inputs for that card?

Not sure about what standard profiles are available for interfaces with that many ports, but if there are no profiles that work for you, you can always set the interface to Pro Audio profile and create a virtual sink and virtual source that target whatever AUX ports on the interface you want and provide a default sink with stereo/5.1/whatever channel layout to applications.
