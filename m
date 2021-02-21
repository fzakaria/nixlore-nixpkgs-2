From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add musescore
Date: Sun, 21 Feb 2021 17:32:52 +0000
Message-ID: <111643.c782893925@nixpkgs.nixlore.dev>
In-Reply-To: <111643@nixpkgs.nixlore.dev>
References: <111643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111643#issuecomment-782893925
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally instead of the magic delays you would use a shorter delay and loop until the condition is satisfied. This way it won't waste too long waiting and you can have a higher timeout to avoid flake failures. For things that are expected to be "instant" like opening the find menu 1s delay is probably fine.

I think overall it looks ok. Some thoughts:

- It appears that you are skipping by some sort of tutorial. It would be nice to add some comments about doing this. And ideally some easier way to bypass it that won't break if the number of screens of the tutorial changes. However if that isn't possible that is fine.
- A graphical application and screenshotting the PDF seems like overkill. Maybe just check that the file exists and is a PDF? Maybe using `pdfgrep` if you think it is useful to search for a string or two.
