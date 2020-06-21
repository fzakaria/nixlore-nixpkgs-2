From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Sun, 21 Jun 2020 21:56:26 +0000
Message-ID: <89806.c647186851@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-647186851
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've managed to connect in using util/storebrowse, so at least there's a workable solution - maybe worth including this into bin as well.

:+1:

> Looking at the gdb stacktrace, it looks like it's failing while trying to launch a WebKit browser. Not sure if there's anything else that WebKit requires on top of everything else.

This happened while you were *just* starting `./result/bin/selfservice`?

----

Can you remove `~/.ICAClient` again and check if any daemons (like the AuthDaemon) are running (`ps aux | grep citrix`)? If that's the case, please kill those processes first and then run `./result/bin/selfservice` again.

Plesae note that this only works if this autodiscovery of your Netscaler Gateway is enabled (IIRC, may be wrong though).

To test the selfservice you should(tm) be able to do something like this:

```
$ # download receiverconfig (in the Netscaler Gateway you can click on the top-right menu and then hit "Activate"
$ ./result/opt/citrix-icaclient/util/storebrowse -C ~/Downloads/receiverconfig.cr
$ # now there should be a new "store"
$ ./result/bin/selfservice
$ # the selfservice should start up now and ask for your credentials.
```
