From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hcloud: 1.29.0 -> 1.29.5
Date: Mon, 25 Apr 2022 22:09:43 +0000
Message-ID: <170335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170335
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hcloud: 1.29.0 -> 1.29.5
* Enable tests
```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestSuggestCandidates
=== RUN   TestSuggestCandidates/no_prefix_available
=== RUN   TestSuggestCandidates/prefix_available
--- PASS: TestSuggestCandidates (0.00s)
    --- PASS: TestSuggestCandidates/no_prefix_available (0.00s)
    --- PASS: TestSuggestCandidates/prefix_available (0.00s)
=== RUN   TestSuggestArgs
=== RUN   TestSuggestArgs/suggest_first_argument_but_no_vfs_provided
=== RUN   TestSuggestArgs/suggest_second_argument_but_no_vfs_provided
=== RUN   TestSuggestArgs/suggest_the_only_argument
=== RUN   TestSuggestArgs/suggest_the_second_of_three_possible_arguments
=== RUN   TestSuggestArgs/skip_suggestions_using_SuggestNothing
=== RUN   TestSuggestArgs/skip_suggestions_using_nil
--- PASS: TestSuggestArgs (0.00s)
    --- PASS: TestSuggestArgs/suggest_first_argument_but_no_vfs_provided (0.00s)
    --- PASS: TestSuggestArgs/suggest_second_argument_but_no_vfs_provided (0.00s)
    --- PASS: TestSuggestArgs/suggest_the_only_argument (0.00s)
    --- PASS: TestSuggestArgs/suggest_the_second_of_three_possible_arguments (0.00s)
    --- PASS: TestSuggestArgs/skip_suggestions_using_SuggestNothing (0.00s)
    --- PASS: TestSuggestArgs/skip_suggestions_using_nil (0.00s)
PASS
ok  	github.com/hetznercloud/cli/internal/cmd/cmpl	0.002s
=== RUN   TestValidateFirewallIP
=== RUN   TestValidateFirewallIP/Valid_CIDR_(IPv4)
=== RUN   TestValidateFirewallIP/Valid_CIDR_(IPv6)
=== RUN   TestValidateFirewallIP/Invalid_IP
=== RUN   TestValidateFirewallIP/Missing_CIDR_notation_(IPv4)
=== RUN   TestValidateFirewallIP/Missing_CIDR_notation_(IPv6)
=== RUN   TestValidateFirewallIP/Host_bit_set_(IPv4)
=== RUN   TestValidateFirewallIP/Host_bit_set_(IPv6)
--- PASS: TestValidateFirewallIP (0.00s)
    --- PASS: TestValidateFirewallIP/Valid_CIDR_(IPv4) (0.00s)
    --- PASS: TestValidateFirewallIP/Valid_CIDR_(IPv6) (0.00s)
    --- PASS: TestValidateFirewallIP/Invalid_IP (0.00s)
    --- PASS: TestValidateFirewallIP/Missing_CIDR_notation_(IPv4) (0.00s)
    --- PASS: TestValidateFirewallIP/Missing_CIDR_notation_(IPv6) (0.00s)
    --- PASS: TestValidateFirewallIP/Host_bit_set_(IPv4) (0.00s)
    --- PASS: TestValidateFirewallIP/Host_bit_set_(IPv6) (0.00s)
PASS
ok  	github.com/hetznercloud/cli/internal/cmd/firewall	0.003s
=== RUN   TestDescribe
--- PASS: TestDescribe (0.00s)
PASS
ok  	github.com/hetznercloud/cli/internal/cmd/location	0.003s
=== RUN   TestList
--- PASS: TestList (0.00s)
PASS
ok  	github.com/hetznercloud/cli/internal/cmd/network	0.003s
=== RUN   TestTableOutput
=== RUN   TestTableOutput/AddAllowedFields
=== RUN   TestTableOutput/AddFieldAlias
=== RUN   TestTableOutput/AddFieldOutputFn
=== RUN   TestTableOutput/ValidateColumns
=== RUN   TestTableOutput/WriteHeader
=== RUN   TestTableOutput/WriteLine
=== RUN   TestTableOutput/Columns
--- PASS: TestTableOutput (0.00s)
    --- PASS: TestTableOutput/AddAllowedFields (0.00s)
    --- PASS: TestTableOutput/AddFieldAlias (0.00s)
    --- PASS: TestTableOutput/AddFieldOutputFn (0.00s)
    --- PASS: TestTableOutput/ValidateColumns (0.00s)
    --- PASS: TestTableOutput/WriteHeader (0.00s)
    --- PASS: TestTableOutput/WriteLine (0.00s)
    --- PASS: TestTableOutput/Columns (0.00s)
=== RUN   TestFieldName
--- PASS: TestFieldName (0.00s)
PASS
ok  	github.com/hetznercloud/cli/internal/cmd/output	0.002s
=== RUN   TestCreate
--- PASS: TestCreate (0.00s)
=== RUN   TestDelete
--- PASS: TestDelete (0.00s)
=== RUN   TestDescribe
--- PASS: TestDescribe (0.00s)
=== RUN   TestAddLabel
--- PASS: TestAddLabel (0.00s)
=== RUN   TestRemoveLabel
--- PASS: TestRemoveLabel (0.00s)
=== RUN   TestList
--- PASS: TestList (0.00s)
=== RUN   TestUpdateName
--- PASS: TestUpdateName (0.00s)
PASS
ok  	github.com/hetznercloud/cli/internal/cmd/placementgroup	0.003s
=== RUN   TestAddToPlacementGroup
--- PASS: TestAddToPlacementGroup (0.00s)
=== RUN   TestCreate
--- PASS: TestCreate (0.00s)
=== RUN   TestRemoveFromPlacementGroup
--- PASS: TestRemoveFromPlacementGroup (0.00s)
PASS
ok  	github.com/hetznercloud/cli/internal/cmd/server	0.003s
=== RUN   TestOnlyOneSet
=== RUN   TestOnlyOneSet/only_arg_emtpy
=== RUN   TestOnlyOneSet/only_arg_non-empty
=== RUN   TestOnlyOneSet/first_arg_non-empty,_rest_empty
=== RUN   TestOnlyOneSet/at_least_one_other_arg_non-empty
=== RUN   TestOnlyOneSet/only_one_arg_non-empty
--- PASS: TestOnlyOneSet (0.00s)
    --- PASS: TestOnlyOneSet/only_arg_emtpy (0.00s)
    --- PASS: TestOnlyOneSet/only_arg_non-empty (0.00s)
    --- PASS: TestOnlyOneSet/first_arg_non-empty,_rest_empty (0.00s)
    --- PASS: TestOnlyOneSet/at_least_one_other_arg_non-empty (0.00s)
    --- PASS: TestOnlyOneSet/only_one_arg_non-empty (0.00s)
PASS
ok  	github.com/hetznercloud/cli/internal/cmd/util	0.002s
```

* Minor refactoring

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170335
base-commit: e8e87beee7180af805ee92a7836f20189e3fb0d6
