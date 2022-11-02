From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpmcore: patch trustedprefixes
Date: Wed, 02 Nov 2022 18:04:59 +0000
Message-ID: <191822.c1301027189@nixpkgs.nixlore.dev>
In-Reply-To: <191822@nixpkgs.nixlore.dev>
References: <191822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191822#issuecomment-1301027189
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for pushing our paths to trustedprefixes file, we would need to path this part of the code
```
    if (dirname == QStringLiteral("bin") || dirname == QStringLiteral("sbin")) {
        prefix.cdUp();
    }
```
To something maybe like
```
    if (dirname == QStringLiteral("bin") || dirname == QStringLiteral("sbin") || dirname <starts with long hash or something>) {
        prefix.cdUp();
    }
```
and then add `/nix/store` to trusted prefixes. I'm thinking the current implementation requires less patching and fewer modified files, so would probably be preferable.
