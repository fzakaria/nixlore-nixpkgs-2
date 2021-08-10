From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: format
Date: Tue, 10 Aug 2021 18:33:52 +0000
Message-ID: <133165.c896221426@nixpkgs.nixlore.dev>
In-Reply-To: <133165@nixpkgs.nixlore.dev>
References: <133165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133165#issuecomment-896221426
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To just reiterate the technical aspects I already brought up in https://github.com/NixOS/nixpkgs/pull/133360:

- It breaks `git blame`. For example if I wanted to see when these build flags were last changed:
  ![screenshot1](https://user-images.githubusercontent.com/86169957/128911631-ade9b5bc-cbef-486c-9e04-e32d4f10b616.png)
  Right now I can still go back one commit and look at the blame before the formatting, but once there are new changes in the file, I will not get the full picture.
- It breaks `git revert`, `git merge` and the likes for commits before the formatting. For example if I wanted to revert the last nss update:
  ![screenshot1](https://user-images.githubusercontent.com/86169957/128912334-555e4b7f-fa32-4591-8c6b-321ae5f6c591.png)
  Gosh, now I have to resolve a conflict first.

So from my point of view this brings many annoyances and not a lot of advantages. A less invasive way like requiring a well-defined formatting on all newly changed lines would seem much more appropriate to me.

Of course there will be some people like you who think this should be done, and others like me who think it shouldn't be done. But this is why we should discuss it first instead of "just doing" it.
