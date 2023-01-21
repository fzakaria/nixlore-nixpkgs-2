From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature Request] systemd config check
Date: Sat, 21 Jan 2023 14:50:55 +0000
Message-ID: <211048.c1399265470@nixpkgs.nixlore.dev>
In-Reply-To: <211048@nixpkgs.nixlore.dev>
References: <211048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211048#issuecomment-1399265470
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reuse systemd's configuration checking logic, so that we can find bugs at build time. (but this solution requires less works).

I tried to run systemd-analyze verify as a build time check about two years ago, and it's hopeless. The way systemd-analyze works is (was?) by submitting the content of the unit file to pid 1 and checking if it complains. Obviously it does not work in the sandbox.
