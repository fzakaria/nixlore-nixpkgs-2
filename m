From: "Dekker1" <Dekker1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve the minizinc and minizincide package
Date: Mon, 23 Nov 2020 23:57:47 +0000
Message-ID: <104409.c732494265@nixpkgs.nixlore.dev>
In-Reply-To: <104409@nixpkgs.nixlore.dev>
References: <104409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104409#issuecomment-732494265
X-GitHub-Login: Dekker1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to answer some of your questions:

The MiniZinc compiler has various dependencies to allow interoperability with solvers:

- Gecode is compiled into the compiler for some internal functionality (like regular and presolving and as a builtin solver `gecode_presolver`
- Coin BC is compiled into the compiler as a builtin MIP solver.
- The header files of CPlex, Gurobi, SCIP, and XPress are used so they can be loaded at runtime 

The default configuration of the IDE is found in the `libminizinc` repository under `share/minizinc/Preferences.json`. (The IDE was never intended to work without the main MiniZinc driver)

Gecode has an optional Qt dependency to allow users to visualise the search process using "Gist". This will open a window with the search tree and each node and edge can be inspected to reveal Gecode's internal information. This can be a very valuable tool for Modellers. In the MiniZinc distribution we include two versions of Gecode and it's solver configuration. One without the Qt dependency that can be used for general solving (and can be easily moved/changed without messing with Qt dependencies, e.g., use without the IDE) and one with the Qt dependency that is called using a script to always open the Gist window.

CPProfiler is a newer project with similar (but more broader) goals to Gist. CPProfiler can be used to visualise and inspect the search process of various different solvers including Gecode, Chuffed, and Choco. It has more advanced features such as inspecting no-goods (things learnt during search) and replaying searches from one solver on another solver. It does however lack the ability to interactively search the problem. CPProfiler is however easy to support. As long as you build Gecode, Chuffed, and the IDE with all its submodules checked out, then the builds should automatically include it.

In general it might be good advise to consult the GitLab CI configurations as they should show exactly the commands used to combine all the packages.
