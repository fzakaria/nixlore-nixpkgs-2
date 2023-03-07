From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.pantheon "Login with elementary-greeter" subtest is flaky
Date: Tue, 07 Mar 2023 13:54:02 +0000
Message-ID: <211366.c1458213429@nixpkgs.nixlore.dev>
In-Reply-To: <211366@nixpkgs.nixlore.dev>
References: <211366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211366#issuecomment-1458213429
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to reproduce the failure once on my laptop when I am testing something like

```python3
with subtest("Login with elementary-greeter"):
   machine.send_chars("${user.password}\n")
   machine.sleep(20)
   machine.screenshot("screen")
```

So now I have some screenshots.

![screen](https://user-images.githubusercontent.com/20080233/223442057-b03e2550-cae5-4ab7-9ba7-8ff566186d91.png)

It looks like the password entry isn't focused
