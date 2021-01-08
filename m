From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules-closure.sh: rewrite to use modinfo
Date: Fri, 08 Jan 2021 16:18:03 +0000
Message-ID: <107871.c756847265@nixpkgs.nixlore.dev>
In-Reply-To: <107871@nixpkgs.nixlore.dev>
References: <107871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107871#issuecomment-756847265
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> blush That's very kind of you. Let's say that I went enough times through quoting hell that I now know my path through that hell. :-) Also I never worked with arrays in bash. In line 124, is there a particular reason why you don't use `-n` or `-z`? Generally, this seems like the safer path (though in this case it doesn't matter). On line 73, in the comment, you have a double "if".
> 
> Thank you for your work on #60416!

The motivation for the `+x` pattern in line 124 is that it also works if the arrays elements are empty strings (i.e. it actually checks for the presence of the entry in the array).
The double `if`is fixed, thanks!
