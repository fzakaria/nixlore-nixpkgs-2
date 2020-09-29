From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS seems to be not able to restrict IPV6 address range
Date: Tue, 29 Sep 2020 02:46:50 +0000
Message-ID: <98567.c700393010@nixpkgs.nixlore.dev>
In-Reply-To: <98567@nixpkgs.nixlore.dev>
References: <98567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98567#issuecomment-700393010
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/export/data1                 192.168.1.0/24 (rw,insecure,no_subtree_check)
```

I finally find that the space between the subnet address and the options is the root of everything!

I remove this space so that this line becomes
```
/export/data1                 192.168.1.0/24(rw,insecure,no_subtree_check)
```
Then everything is OK now.

So dangerous this tricky is!

> What happens if you specify an ipv6 network from which to limit access?
