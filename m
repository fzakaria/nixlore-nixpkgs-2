From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 07 Dec 2022 22:40:21 +0000
Message-ID: <175649.c1341687569@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1341687569
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

something that checks for unsubstituted template variables would be good ( these `@gettextNeedsLdflags@`)
it will make the migrations much easier

quick `grep -E`/`rg` pattern `'@(.*?)@'`

a good regex would not match 
![image](https://user-images.githubusercontent.com/56650223/206316559-300a6259-da26-4798-85e3-67ee9bef2845.png)
and 
![image](https://user-images.githubusercontent.com/56650223/206316590-5a71cb67-ff51-445f-bab8-d609ca588b9e.png)


EDIT:
doesn't match either of those
```
rg '@(?!.*[\[\/\.])(\S+?)@' --pcre2
```
https://regex101.com/r/ehLlVD/1
