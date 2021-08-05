From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 21.05: buildPythonApplication import conflict when two applications are built using different interpreter versions and same named dependencies
Date: Thu, 05 Aug 2021 11:07:38 +0000
Message-ID: <132761.c893370268@nixpkgs.nixlore.dev>
In-Reply-To: <132761@nixpkgs.nixlore.dev>
References: <132761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132761#issuecomment-893370268
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no separate `PYTHONPATH` for the different interpreters and `buildPythonPackage` propagates inputs. Propagation of inputs is what we need to get rid off, especially the interpreter which has the hook for setting up `PYTHONPATH`. https://github.com/NixOS/nixpkgs/pull/102613
