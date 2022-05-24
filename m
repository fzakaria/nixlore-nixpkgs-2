From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some plugins for haskell-language-server 8.10.7 are missing
Date: Tue, 24 May 2022 10:07:21 +0000
Message-ID: <168064.c1135706256@nixpkgs.nixlore.dev>
In-Reply-To: <168064@nixpkgs.nixlore.dev>
References: <168064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168064#issuecomment-1135706256
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that’s unfortunate. So turns out: My hlint patch made the hlint plugin compile, but not actually work:
```
Message: 
  src/Ide/Plugin/Hlint.hs:(250,7)-(258,48): Non-exhaustive patterns in function srcSpanToRange
```
but when I test this I actually see that error message in my editor:

![image](https://user-images.githubusercontent.com/1651325/170005823-dfa37633-098b-4a98-983c-ba56dba21af2.png)

I had asked upstream for help as to how to fix this, but haven’t gotten a reaction: https://github.com/haskell/haskell-language-server/issues/2728

Besides that formatting with fourmolu seems to work for me.

If you don‘t get the above error message when you have something which should trigger hlint in your could then I guess there is an issue in your setup?
