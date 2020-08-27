From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: fix subjectAltName in test snakeoil certs
Date: Thu, 27 Aug 2020 10:57:52 +0000
Message-ID: <96149.c681876780@nixpkgs.nixlore.dev>
In-Reply-To: <96149@nixpkgs.nixlore.dev>
References: <96149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96149#issuecomment-681876780
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if there could be a race condition or transient failure where these lines:

```
      client.succeed("curl https://acme.test:15000/roots/0 > /tmp/ca.crt")
      client.succeed("curl https://acme.test:15000/intermediate-keys/0 >> /tmp/ca.crt")
```

Are producing the wrong output? curl doesn't have --fail so potentially they could be 404s or something
