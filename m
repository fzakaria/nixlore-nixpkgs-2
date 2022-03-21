From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Mon, 21 Mar 2022 10:31:11 +0000
Message-ID: <152113.c1073732589@nixpkgs.nixlore.dev>
In-Reply-To: <152113@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#issuecomment-1073732589
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have sound working now. I am not sure exactly what fixed it but it seems to be some combination of these things:

Pull latest nixpkgs master branch.

Set `sound.enableOSSEmulation = true`.

Set:

```
  sound.extraConfig = ''
    defaults.pcm.card 2
    defaults.ctl.card 2
  '';
```

Maybe my audio had been routed to the HDMI on my video card or something? I tried all the diagnostic tools I could find by google search and didn't turn up anything interesting.

EDIT: Audio is working in Resolve but _but not in other applications anymore_. Such is life. Still my biggest problem now is the Studio license key (still) failing to activate.
