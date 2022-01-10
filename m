From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Mon, 10 Jan 2022 00:21:39 +0000
Message-ID: <153540.c1008455399@nixpkgs.nixlore.dev>
In-Reply-To: <153540@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#issuecomment-1008455399
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a bit strange. Is this just a Javascript lib, or an executable script too?
> 
> It is the a webapp, meant to be served using webserver. There are some scripts for quick start (serving using websockify). The entry is ./vnc.html

Well, if I can bring a bit of personal experience, I packaged a Javascript application, namely, [BQN](https://github.com/NixOS/nixpkgs/blob/536dfd02249058e7f626c4c2c883cec936328952/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix#L9).
It is packaged as a shell script that calls Node.JS with arguments. All of this is more or less transparent to the user: she just runs `nix-env -i mbqn` to install BQN, and after that she just calls `BQN` on a Terminal window.

I would expect more or less the same thing here in the case of NoVNC: a shell script that runs novnc inside some interpreter (in the case here, a web browser). 

However, your Nix expressions is merely throwing all the files in the $out directory.

How exactly do you expect this application should be used?

[The webpage of the project](https://novnc.com/info.html) says it is a VNC client that runs inside a (modern) browser. Therefore, I suppose the use case would be something like "I am an user, and when I click this fancy button, it opens the VNC login screen".

As you said, it uses a `vnc.html` file as an entry point. How can this be exposed to the user? 
It is not so much practical to tell the user to open a file in `/nix/store/aHugeHashNixUsesToStoreTheFile-novnc-1.0.0/share/novnc/novnc.html`...
