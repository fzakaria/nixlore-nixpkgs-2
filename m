From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shelldap: 1.4.0 -> 1.5.1
Date: Fri, 29 Sep 2023 14:07:40 +0000
Message-ID: <257777.r1650859646@nixpkgs.nixlore.dev>
In-Reply-To: <257777@nixpkgs.nixlore.dev>
References: <257777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257777#pullrequestreview-1650859646
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ofborg is reporting a src hash mismatch

```
trying https://github.com/mahlonsmith/shelldap/archive/refs/tags/v1.5.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 26030    0 26030    0     0   147k      0 --:--:-- --:--:-- --:--:--  147k
unpacking source archive /build/v1.5.1.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/b1wa8hhbrclbvwysdz40qdw8ffady4wz-source.drv':
         specified: sha256-xaizHuf/0x32UY3lQFYmI7EKxHRO72aoI9IuKj6yqcQ=
            got:    sha256-67ttAXzu9pfeqjfhMfLMb9vWCXTrE+iUDCbamqswaLg=
error: 1 dependencies of derivation '/nix/store/4ibv0zgmjd9qamhp8v2lnb61s8majsfl-perl5.38.0-shelldap-1.5.1.drv' failed to build
```

locally I can confirm this:

```
[yuka@m1:~]$ nix-prefetch-github mahlonsmith shelldap --rev v1.5.1
{
    "owner": "mahlonsmith",
    "repo": "shelldap",
    "rev": "54885085b8ec0b8063f4144bfa80ba4b72698f39",
    "hash": "sha256-67ttAXzu9pfeqjfhMfLMb9vWCXTrE+iUDCbamqswaLg="
}

[yuka@m1:~]$ 

```
