From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Fix installed version regexp
Date: Thu, 30 Sep 2021 19:11:46 +0000
Message-ID: <140046.r768241252@nixpkgs.nixlore.dev>
In-Reply-To: <140046@nixpkgs.nixlore.dev>
References: <140046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140046#pullrequestreview-768241252
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That doesn't seem right. Later in this code the result of this check is used for string comparison. For instance, if a current version of systemd is 249.9, and we are going to install 249.10 then the comparison will fail.

```python
>>> "249.10" > "249.9"
False
```

(to be fair, the code below was wrong previously, however it likely wouldn't cause issues until release of systemd 1000)
