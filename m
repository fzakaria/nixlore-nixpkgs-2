From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache module can't do ip-based VirtualHosts
Date: Sun, 21 Aug 2022 19:54:54 +0000
Message-ID: <187645.c1221610466@nixpkgs.nixlore.dev>
In-Reply-To: <187645@nixpkgs.nixlore.dev>
References: <187645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187645#issuecomment-1221610466
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apache _does_ allow virtualhost's ip/port pairs to overlap in whatever ways. Here's (simplified) what I typically do on my laptop:
```
Listen *:80
<VirtualHost 127.0.0.1:80>
    VirtualDocumentRoot [map *.localhost to ~/dev/*/]
</VirtualHost>
<VirtualHost *:80>
    VirtualDocumentRoot [map *.whatever to ~/dev/public/*
</VirtualHost>
```
This works beautifully. I have access each ``~/dev/*/`` by going to ``http://DIRNAME.localhost``, but other machines on the network can only access ``~/dev/public/*/``

The ``Listen`` directives clash in the way that you understand (apache won't run), but the listen-like values that appear  ``<VirtualHost [HERE]>`` can overlap in a myriad of ways and apache is fine with it, and chooses the correct VirtualHost in my experience.
