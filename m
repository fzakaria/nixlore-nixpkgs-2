From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: add system-wide configuration file
Date: Sun, 23 Jun 2024 22:43:53 +0000
Message-ID: <213244.c2185346335@nixpkgs.nixlore.dev>
In-Reply-To: <213244@nixpkgs.nixlore.dev>
References: <213244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213244#issuecomment-2185346335
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. As a C++ dev, I'd like to see for example `std::vector` contents printed with gdb. This requires [pretty printer](https://sourceware.org/gdb/current/onlinedocs/gdb.html/Pretty_002dPrinter-Introduction.html#Pretty_002dPrinter-Introduction) scripts, which at least for C++ STL means some Python scripts. These don't work out of the box on nixOS, and I am suspicious of the /etc paths copied in the current nixpkgs like `--with-system-gdbinit=/etc/gdb/gdbinit` since they don't seem to exist and the commit message says that it was copied from debian and arch. You can see what people do for Ubuntu to make this work for example [here](https://gist.github.com/daverigby/99dae6997bced43a8fcdbfcb15e36116) and I'm struggling to figure out how to do something similar on NixOS while a lack of STL pretty printers makes my development iteration loop more time consuming with more log statements necessary.
