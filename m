From: "Hal223" <Hal223@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.5.4 -> 0.5.11
Date: Sun, 13 Dec 2026 20:38:04 +0000
Message-ID: <601763.c7679932559@nixpkgs.nixlore.dev>
In-Reply-To: <601763@nixpkgs.nixlore.dev>
References: <601763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601763#issuecomment-7679932559
X-GitHub-Login: Hal223
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin had the following tests failed , added the following skips for Darwin tests, rerunning nixpkgs-review-gha 
```
workspace_server::host::root::tests::file_operations
workspace_server::host::workspace::tests::language_servers_hear_of_the_files_the_workspace_changes
workspace_server::host::workspace::tests::open_documents_follow_a_rename_and_survive_a_delete
```

all leading to the same Error:

    Error during a `trash` operation: Unknown { description: "No such file or directory (os error 2)" 

Looks like workspace_server is new since update to 0.5.4 these tests were not in last sandbox build
https://github.com/wegank/nixpkgs-review-gha/actions/runs/41114042686/job/124263603387


In fresh's source, `services/trash.rs`

    trash::delete(path).map_err(std::io::Error::other)


in Fresh's source `crates/fresh-editor/Cargo.toml` sets trash version to 5.2.5 or newer compatible

    trash = { version = "5.2.5", optional = true }



In [trash-5.2.6/src/macos/mod.rs](https://docs.rs/crate/trash/5.2.6/source/src/macos/mod.rs)
trash calls `osascript` so apple finder does the delete 

so it looks like `osascript` will not start in the sandbox.
I would expect the Darwin build sandbox to not provide macOS system programs from `/usr/bin`
build logs also do not show a mac Finder session, supports that theory
