From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Fri, 02 Sep 2022 04:46:45 +0000
Message-ID: <189217.c1235062094@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1235062094
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to do addOpenGLRunpath autoAddOpenGLRunpathHook

@jonringer I forget to mention that cuda is not necessary, only adding /run/opengl/lib to LD_LIBRARY_PATH is enough. cuda only adds two features which are not needed to decode videos.

I do not think autoAddOpenGLRunpathHook will make a different result. Modifying runpath does not work in this case for some reason.
