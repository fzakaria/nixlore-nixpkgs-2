From: "Zylanx" <Zylanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: Blazor ServerApp fails inside dockerTools
Date: Fri, 23 Jun 2023 09:33:04 +0000
Message-ID: <239187.c1604007868@nixpkgs.nixlore.dev>
In-Reply-To: <239187@nixpkgs.nixlore.dev>
References: <239187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239187#issuecomment-1604007868
X-GitHub-Login: Zylanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue, it is that Blazor fails to follow symbolic links. This is an issue with ASP.NET seemingly.

The solution is to change the working directory to the store path "/lib". 

Closing and checking for/opening an issue on the ASP.NET repository.
