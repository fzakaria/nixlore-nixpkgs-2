From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl malformed JSON string, neither array, object, number, string or atom, at character offset 0
Date: Thu, 15 Feb 2024 11:59:55 +0000
Message-ID: <126971.c1945957036@nixpkgs.nixlore.dev>
In-Reply-To: <126971@nixpkgs.nixlore.dev>
References: <126971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126971#issuecomment-1945957036
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that this is a bug in File::Slurp's atomic implementation of `write_file`. A bug in the sense that it doesn't actually commit the writes to the filesystem, and file corruption can occur if the FS isn't fully synced before power off.

This is where we use this function: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl#L23

And this is its source, emphasis on the atomic code path: https://metacpan.org/dist/File-Slurp/source/lib/File/Slurp.pm#L330

Unfortunately, `write(tmp, data), rename(tmp, new)` is not enough for an atomic write. You also need to `fsync(tmp)` in between `write()` and `rename()`. A plain `rename()` is atomic only in the sense that the rename operation is atomic, but it doesn't ensure that whatever is in the old file is actually synced to disk.

See this `google/renameio` Go library bug for more explanation: https://github.com/google/renameio/issues/11

(An fsync on the parent dir would still be required to actually have a durable write to disk, but a tmp file fsync is enough to guarantee that the worst case is stale data instead of file corruption.)
