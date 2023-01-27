From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glom crashes when making new file
Date: Fri, 27 Jan 2023 17:50:40 +0000
Message-ID: <212991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212991
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```debug: bool Glom::Frame_Glom::connection_request_password_and_choose_new_database_name(): unused database name successfully found: glom_untitled
SUGGEST META UPDATE Returned FALSE: column c.consrc does not exist
LINE 1: ...S "constraint_type", CASE c.contype WHEN 'c' THEN c.consrc E...
                                                             ^
HINT:  Perhaps you meant to reference the column "c.conkey" or the column "c.conbin".
SUGGEST META UPDATE Returned FALSE: column c.consrc does not exist
LINE 1: ...S "constraint_type", CASE c.contype WHEN 'c' THEN c.consrc E...
                                                             ^
HINT:  Perhaps you meant to reference the column "c.conkey" or the column "c.conbin".
SUGGEST META UPDATE Returned FALSE: column c.consrc does not exist
LINE 1: ...S "constraint_type", CASE c.contype WHEN 'c' THEN c.consrc E...
                                                             ^
HINT:  Perhaps you meant to reference the column "c.conkey" or the column "c.conbin".
bool Glom::DbUtils::update_gda_metastore_for_table(const Glib::ustring&): update_meta_store_table() failed: column c.consrc does not exist
LINE 1: ...S "constraint_type", CASE c.contype WHEN 'c' THEN c.consrc E...
                                                             ^
HINT:  Perhaps you meant to reference the column "c.conkey" or the column "c.conbin".
bool Glom::DbUtils::add_standard_tables(const std::shared_ptr<const Glom::Document>&): add_standard_tables(): create_table(prefs) failed.
bool Glom::DbUtils::create_database(const std::shared_ptr<Glom::Document>&, const Glib::ustring&, const Glib::ustring&, const std::function<void()>&): add_standard_tables() failed.
void Glom::Utils::get_glade_widget_with_warning(const string&, const Glib::ustring&, T_Widget*&) [with T_Widget = Gtk::Dialog; std::string = std::__cxx11::basic_string<char>]: The resource at “/org/gnome/glom/data/ui/glom_developer.glade” does not exist
```
### Steps To Reproduce
1. Open glom
2. Make new file

### Additional context
Glom doesn't support above postgres11 according to this upstream bug report: https://gitlab.gnome.org/GNOME/glom/-/issues/9

On nixpkgs master@42bee50625c

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.228, NixOS, 22.11 (Raccoon), 22.11.20230121.339fc3d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - channels(r): `""`
 - nixpkgs: `/home/user/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212991
