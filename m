From: "micked" <micked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building polars fails with cmake dependency error
Date: Mon, 09 Jan 2023 07:21:41 +0000
Message-ID: <186245.c1375199971@nixpkgs.nixlore.dev>
In-Reply-To: <186245@nixpkgs.nixlore.dev>
References: <186245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186245#issuecomment-1375199971
X-GitHub-Login: micked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure: #209839

Let me know if anything needs to be updated

Edit: I had to add:
```
propagatedBuildInputs = if pythonOlder "3.10" then [ typing-extensions ] else [];
```

to get the Python39 package to build. I hope that's the ideomatic way of doing that.
