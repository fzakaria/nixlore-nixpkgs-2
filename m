From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Fri, 17 Jun 2022 18:25:09 +0000
Message-ID: <177530.c1159130810@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1159130810
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed parallel configure
with 32 cores, the build now takes 400 seconds instead of 500 seconds = 20% faster

codegen must run serial
QtCore codegen must run before QtOpenGL codegen
because QtCore defines `%Feature PyQt_OpenGL_ES2`
