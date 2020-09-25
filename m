From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Streaming `toPretty`
Date: Fri, 25 Sep 2020 14:31:50 +0000
Message-ID: <98761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98761
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change
This changes the implementation of `lib.generators.toPretty` significantly

### Output streaming

Adds the ability to stream its output in a generic way. This can be done using the new `initialState` and `nextState` arguments, which thread some arbitrary state through the execution. `nextState` is a function that takes two arguments:
- line: A string, this is the line that was generated and should be processed
- state: The state as returned by the previous invocation of this function (from the previous line, or `initialState` for the first invocation)

The function should then return the new state, incorporating the given line into it. The function may also abort execution by returning an attribute set with a `return` attribute.

The result of the `toPretty` call will be the last state.

Examples:
- tracing lines:
    ```nix
    {
      nextState = builtins.trace;
    }
    ```
- tracing only 10 lines:
    ```nix
    {
      nextState = line: left:
        if left == 0 then { return = null; }
        else builtins.trace line (left - 1);
      initialState = 10;
    }
- collecting a list of lines:
    ```nix
    {
      nextState = line: list: list ++ [ line ];
      initialState = [];
    }
    ```
- Tracing lines but trimmed to 80 chars wide
    ```nix
    {
      nextState = line: builtins.trace (builtins.substring 0 80 line);
    }
    ```

#### Limiting recursion depth

Allows the function to stop recursing at a certain depth using the `recursionLimit` argument. Attribute sets that aren't recursed into are shown as `{ <N attributes> }`, while lists are shown as `[ <N elements> ]`. The number of items is shown because that information is available without recursing.

#### Handling failing values

Values that fail to evaluate are shown as `<failure>`. This was a bit tricky to get right, but the implementation here should be very solid.

#### Printing of string-coercible attribute sets

Attribute sets that have an `outPath` or `__toString` attribute are now printed by using `toString` on it.

Ping @Profpatsch @edolstra 

## Things done

- [ ] Write tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98761
base-commit: 91c74eeae3330a42b3d825a588a598440ec2802f
