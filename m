From: "DGollings" <DGollings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Sun, 04 Sep 2022 19:24:29 +0000
Message-ID: <184511.c1236400428@nixpkgs.nixlore.dev>
In-Reply-To: <184511@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#issuecomment-1236400428
X-GitHub-Login: DGollings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two requests from my end
adding this near the end really simplifies playwright finding and using the patched browsers automatically:
```
 shellHook = ''
    export PLAYWRIGHT_BROWSERS_PATH=${browsers-linux}
  '';
```
although I just noticed your comment at the top, but that could be handled by the platform variable?

docs here:
https://playwright.dev/docs/browsers#managing-browser-binaries

And the other:
to my mild surprise I appear to be the only one interested in using the nodejs version of Playwright. This PR handles two things:
getting the patched browser binaries in the correct spot
retrieving the required python dependencies

I can say that from my experience the node version only cares about the binaries. I'm not fundamentally opposed to having a couple extra Python dependencies installed as well, but would it not make sense to split this into two files? The Playwright browser bit and the Python Playwright dependencies? Then have the python one import the browsers part?
so say 
`development/web/playwright` and `development/python-modules/playwright`

I'm happy to (attempt) to help, but as I mentioned earlier, I've only switched this past week
