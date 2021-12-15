From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyarrow and tensorflow results segfault when used together
Date: Wed, 15 Dec 2021 20:19:52 +0000
Message-ID: <150765.c995183090@nixpkgs.nixlore.dev>
In-Reply-To: <150765@nixpkgs.nixlore.dev>
References: <150765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150765#issuecomment-995183090
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In tensorflow the using of the bundled protobuf was introduced when it was updated to 2.4.0 in the commit 69d1e62.

Small clarification: that's not what that commit has done :-) Before that commit TF was using **none** of system dependencies from the `TF_SYSTEM_LIBS` list because that variable was reset during configuration. In that commit `TF_SYSTEM_LIBS` usage was fixed to actually start influencing the build - and it turned out that some of the dependencies provided by the system are not compatible with TF, protobuf being one of them - hence I had to comment it out, but the net effect was that we went from "no system libs are used" to "some system libs are used".

Having said that - looks like switching to system protobuf is not as difficult as it appeared at first, I've created the corresponding pull request. When TF is built with that pull request, your `example.py` runs successfully.
