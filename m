From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Teamviewer' terminated by Segmentation fault (core dumped)
Date: Thu, 20 Jan 2022 00:53:09 +0000
Message-ID: <151784.c1017007758@nixpkgs.nixlore.dev>
In-Reply-To: <151784@nixpkgs.nixlore.dev>
References: <151784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151784#issuecomment-1017007758
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick `linux teamview libpthread start_thread crash` google search lead me to the following:


 -  [TeamViewer 15.17.6 crash on Fedora 34 — TeamViewer Support](https://community.teamviewer.com/English/discussion/114371/teamviewer-15-17-6-crash-on-fedora-34)

    This pretty much looks like the same issue. An excerpt:

     >  I'm having the same problem. The session is running only for 15-20
     >  seconds before TeamViewer crashes on the remote machine.

     >  As a workaround, I have cleaned up all TeamViewer files, downgraded
     >  TeamViewer to the version 15.13.6

     >  I've done fast bisecting and:
     >   -  teamviewer-15.15.5-0.x86_64 - works
     >   -  teamviewer-15.16.8-0.x86_64 - crash
     >   -  teamviewer-15.17.6-0.x86_64 - crash

     >  Now I'm running teamviewer_15.19.3.x86_64.rpm. Under client there is
     >  option: Extras / Options / Remote control / Play computer sounds and
     >  music.

So a workaround would be to disable audio (yet to be tested here).

We can decide to revert back to 15.15.5 hoping federa user find the cause
for us or a newer version fixes the problem.

Alternatively we can attempt to investigate what is wrong with our packaging.
