From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio's visual markdown editor stays loading forever
Date: Wed, 28 May 2025 07:32:34 +0000
Message-ID: <210826.c2915280076@nixpkgs.nixlore.dev>
In-Reply-To: <210826@nixpkgs.nixlore.dev>
References: <210826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210826#issuecomment-2915280076
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest RStudio is an electron app, and indeed, visual editor now works thanks to @TomaSajt . Just for future reference, if you're using Nix on Ubuntu and try to run RStudio, you'll likely end up with an error message. This is due to how Apparmor is set up. 

You will need to create an RStudio-specific AppArmor profile. To do so create this apparmor profile:

```bash
sudo nano /etc/apparmor.d/nix.rstudio
```

Populate it with:

```
profile nix.rstudio /nix/store/*-RStudio-*-wrapper/bin/rstudio flags=(unconfined) {
    userns,
}
```

Save it, load the profile and start RStudio:

```bash
sudo apparmor_parser -r /etc/apparmor.d/nix.rstudio
sudo systemctl reload apparmor
```
