From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Thu, 23 Mar 2023 09:25:34 +0000
Message-ID: <222236.c1480855282@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1480855282
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those settings don't "break" anything, they change font rendering in a way that may look better or worse depending on personal preference on high density displays but pretty much universally looks worse on low-density ones.

They definitely do break something because fonts suddenly became (objectively) a pixelated mess (on *both* the main 4k 32" and secondary 1080p 22") after an upgrade without a config change, so by definition this is breaking.

![image](https://user-images.githubusercontent.com/33968278/227154585-f2f1448f-3c9e-4408-9545-71acc33b6503.png)

Also if you counter-intuitively change the `hardware.hidpi.enable` setting to `false` (or use the new option, anyway) all the aliasing is not disabled and the font does not cause an actual headache to look at anymore 🤷:
![image](https://user-images.githubusercontent.com/33968278/227156396-52699878-3bcf-4f92-b30c-dbf1ecd7f075.png)

Look at this poor guy:
![image](https://user-images.githubusercontent.com/33968278/227156783-5506d8b0-bbe4-421f-a9ba-c1529cc9e258.png)
vs:
![image](https://user-images.githubusercontent.com/33968278/227157008-3a99c7fe-8ab3-4ec8-b431-9a42d8a1bf32.png)

> The option should definitely not be inverted, as I said before. It makes low density screens look worse, not better. It may be preferable to remove the option entirely if the experience is this subjective.

So, if disabling antialiasing makes things worse on both ends, it should just always be enabled by default?
