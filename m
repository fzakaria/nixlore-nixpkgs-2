From: "yakimant" <yakimant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: node-gyp fails to build due to hardcoded Xcode SDK paths in patch
Date: Mon, 26 Jun 2023 09:53:59 +0000
Message-ID: <239371.c1607113875@nixpkgs.nixlore.dev>
In-Reply-To: <239371@nixpkgs.nixlore.dev>
References: <239371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239371#issuecomment-1607113875
X-GitHub-Login: yakimant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think smth like this should help to reproduce:

1. Create `package.json`:
```
{
  "dependencies": {
    "dtrace-provider": "^0.8.8"
  }
}
```
3. `nix-shell --packages nodejs yarn`
4. `NODE_DTRACE_PROVIDER_REQUIRE=hard yarn install --verbose`

Thanks for confirming the issue!
