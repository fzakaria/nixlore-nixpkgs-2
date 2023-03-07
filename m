From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.pantheon "Login with elementary-greeter" subtest is flaky
Date: Tue, 07 Mar 2023 15:15:31 +0000
Message-ID: <211366.c1458347790@nixpkgs.nixlore.dev>
In-Reply-To: <211366@nixpkgs.nixlore.dev>
References: <211366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211366#issuecomment-1458347790
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to give this some try in #219677 since there is no webkitgtk rebuild on master right now.

The main idea:

```py
machine.succeed("XAUTHORITY=/var/lib/lightdm/.Xauthority DISPLAY=:0 xdotool mousemove 512 505 click 1")
machine.sleep(2)
```
