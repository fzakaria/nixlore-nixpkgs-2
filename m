From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE hangs when using brscan5 backend with certain scanners
Date: Thu, 03 Mar 2022 13:47:56 +0000
Message-ID: <162304.c1058058158@nixpkgs.nixlore.dev>
In-Reply-To: <162304@nixpkgs.nixlore.dev>
References: <162304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162304#issuecomment-1058058158
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I don't have a copy of the 1.2.6 driver...

For what it's worth I've confirmed that my DS-640 still works with the 1.2.7-0 driver.

My tests so far have only been through USB, like this `scanimage --device-name=brother5:bus2\;dev4 --format=png -o temp.png`. That does seem to differ from your tests, which are going through saned. 

Does scanimage work for you going direct to your device instead of through saned?

I am getting an error going through saned, but it seems to differ from your report (it doesn't hang).
```
> scanimage --device-name=net:localhost:brother5:bus2\;dev4 --format=png -o temp.png
scanimage: rounded value of br-x from 215.9 to 215.88
scanimage: rounded value of br-y from 355.6 to 355.567
scanimage: sane_start: Invalid argument
```
