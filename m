From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Wed, 15 Jul 2020 16:01:19 +0000
Message-ID: <89806.c658851472@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-658851472
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've tested with the latest:

```
* citrix-workspace 44c44b13d66 citrix_workspace: drop support for gstreamer 0.10
```

`selfservice` is working as expected, however `storebrowse` is not:

```
$ /nix/store/xd75ps309chf9g1j1dch32fjb0swqj1k-citrix-workspace-20.06.0.15/bin/storebrowse -l
Invalid icon size specified 0x7ffe055debe0 valid values are: 16, 32, 48, 64, 128 or 256
```

Note that the previous version works fine (though there's no link in `bin`):

```
$ /nix/store/9845vakivc6m44an1l9rx3rw7p9dq11z-citrix-workspace-20.06.0.15/opt/citrix-icaclient/util/storebrowse -l
$
```

Both runs with cleaned-up `~/.ICAClient`. Not sure if anything changed related to that - are you able to repro on your end?
