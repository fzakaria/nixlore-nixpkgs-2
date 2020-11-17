From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 21:41:21 +0000
Message-ID: <104038.c729230902@nixpkgs.nixlore.dev>
In-Reply-To: <104038@nixpkgs.nixlore.dev>
References: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038#issuecomment-729230902
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found something on OpenJDK mailing list: http://mail.openjdk.java.net/pipermail/jigsaw-dev/2017-February/011269.html

> My assumption is that this was intentional.  Forwarding to the jigsaw team for
> clarification.
> 
> The native libraries associated with java.base are needed in the jmod file in
> order to allow developers to run jlink to produce custom Java runtimes.  So,
> independent of having debug information, delivering a JDK with jmods provides
> the additional benefit of allowing custom runtimes to be produces but comes
> with an increased distribution cost.  
> 
> I suppose we could store stripped shared libraries, but this would result in
> a loss of information and capability when generating custom Java runtimes
> with jlink.
> 
> Bob.
