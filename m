From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an option to disable imagick in NextCloud
Date: Mon, 08 Mar 2021 09:42:46 +0000
Message-ID: <115279.c792625822@nixpkgs.nixlore.dev>
In-Reply-To: <115279@nixpkgs.nixlore.dev>
References: <115279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115279#issuecomment-792625822
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. Any suggestions on a name for the new option? Simply services.nextcloud.imagemagick ?

As imagemagick enabled will remain the default, I'd suggest `services.nextcloud.disableImagemagick`.

> The existing tests only test three different configurations so adding one just for imagick seems like overkill. It should be quite easy though

Yes, adding a fourth VM test just for imagemagick is indeed an overkill IMHO since those tend to be fairly expensive. I'd suggest to write a testcase in `nextcloud/basic.nix`, other integrations such as `davfs` are also tested there.

> Well, that's a different story. We would have to automate the web interface, for that. I think the existing tests are only testing the service, CLI and WebDAV.

Right that could be a non-trivial thing to solve. Maybe check if there's a REST API or a way to implement this with the CLI of `nextcloud-client`. But I don't think it'd be worth spending too much time on this if there's no reasonable way to test :)
