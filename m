From: "DavidRConnell" <DavidRConnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neo4j error: compgen not found
Date: Tue, 20 Jul 2021 20:26:17 +0000
Message-ID: <130112.c883675150@nixpkgs.nixlore.dev>
In-Reply-To: <130112@nixpkgs.nixlore.dev>
References: <130112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130112#issuecomment-883675150
X-GitHub-Login: DavidRConnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pull request I submitted fixes the issue but I'm not sure if it's an acceptable solution as it should add that compgen wrapper to the global environment. Meaning it might mess with anything else that tries to call `compgen`. The problem is it seems like `compgen` is needed in the environment when calling `neo4j`. Should it maybe be put somewhere in `${neo4j}/share` then added to the path in the `makeWrapper` call?

As for the `enterprise` part, @roberth may be right. I don't see any jar files in my `${neo4j}/share` that match the glob there. If that's the only place calling `compgen` it looks safe to delete that line. Where is that code?

I'm also still having problems getting the server to start. Running `neo4j console` gives an error:

```
ERROR Failed to start Neo4j: Starting Neo4j failed: Component 'org.neo4j.server.database.LifecycleManagingDatabase@39529185' was successfully initialized, but failed to start. Please see the attached cause exception "/nix/store/zg9flxzh7g16g4frbxmy8x24grpx3d80-neo4j-3.5.14/share/neo4j/logs/debug.log (Read-only file system)"
```

Which I believe is due to it not being able to write the log files in /nix/store. Is there a way to handle log files in this scenerio or do we need to try to get `neo4j` to write them elsewhere?
